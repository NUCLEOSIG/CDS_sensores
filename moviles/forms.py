from django import forms
from .models import sensormovil




class Formsensoresm(forms.ModelForm):
    class Meta:
        model = sensormovil
        fields = ('idsensor', 'temps1', 'temps2', 'temps3', 'temps4', 'temps5', 'temps6', 'temps7', 'temps8', 'temps9')